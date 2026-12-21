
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
        
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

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


GDLayer::GDLayer(JSONObject* jsonObject) : cameraList(new BasicArrayListD()), effectsList(new BasicArrayListD()){

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    

    std::string name;;
    

                        if(jsonObject->has(gdProjectStrings->NAME))
                        
                                    {
                                    name= jsonObject->getString(gdProjectStrings->NAME);
    

                                    }
                                
                        else {
                            name= Integer.toHexString(this->hashCode());
    

                        }
                            
this->name= name;
    

    bool isVisible;;
    

                        if(jsonObject->has(gdProjectStrings->VISIBILITY))
                        
                                    {
                                    isVisible= jsonObject->getBoolean(gdProjectStrings->VISIBILITY);
    

                                    }
                                
                        else {
                            isVisible= false;
    

                        }
                            
this->isVisible= isVisible;
    

    bool isLightingLayer;;
    

                        if(jsonObject->has(gdProjectStrings->VISIBILITY))
                        
                                    {
                                    isLightingLayer= jsonObject->getBoolean(gdProjectStrings->IS_LIGHTING_LAYER);
    

                                    }
                                
                        else {
                            isLightingLayer= false;
    

                        }
                            
this->isLightingLayer= isLightingLayer;
    

    bool followBaseLayerCamera;;
    

                        if(jsonObject->has(gdProjectStrings->FOLLOW_BASE_LAYER_CAMERA))
                        
                                    {
                                    followBaseLayerCamera= jsonObject->getBoolean(gdProjectStrings->FOLLOW_BASE_LAYER_CAMERA);
    

                                    }
                                
                        else {
                            followBaseLayerCamera= false;
    

                        }
                            
this->followBaseLayerCamera= followBaseLayerCamera;
    

    BasicColor* ambientLightBasicColor;;
    

                        if(jsonObject->has(gdProjectStrings->AMBIENT_LIGHT_COLOR_R))
                        
                                    {
                                    ambientLightBasicColor= BasicColorFactory::getInstance()->createInstanceARGB(BasicColorUtil::getInstance()->ALPHA, jsonObject->getInt(gdProjectStrings->AMBIENT_LIGHT_COLOR_R), jsonObject->getInt(gdProjectStrings->AMBIENT_LIGHT_COLOR_G), jsonObject->getInt(gdProjectStrings->AMBIENT_LIGHT_COLOR_B), this->name);
    

                                    }
                                
                        else {
                            ambientLightBasicColor= BasicColorFactory::getInstance()->BLACK;
    

                        }
                            
this->ambientLightBasicColor= ambientLightBasicColor;
    

                        if(jsonObject->has(gdProjectStrings->CAMERAS))
                        
                                    {
                                    
    JSONArray* camerasJSONArray = jsonObject->getJSONArray(gdProjectStrings->CAMERAS);;
    

    int32_t size = camerasJSONArray->length();;
    

    JSONObject* nextJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= camerasJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->cameraList, new GDLayer(nextJSONObject)));;
    
}


                                    }
                                
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDLAYER_CPP
