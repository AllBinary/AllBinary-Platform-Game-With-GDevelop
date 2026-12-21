
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCESMANAGER_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCESMANAGER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDResourcesManager.h"
        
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
        
#include <org/allbinary/gdevelop/json/resource/GDResourceFactory.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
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

auto GDResourcesManager::NULL_GDRESOURCEMANAGER_owner() -> GDResourcesManager* { static std::unique_ptr<GDResourcesManager> value(new GDResourcesManager(JSONObject::NULL_JSONOBJECT)); return value.get(); }
GDResourcesManager* GDResourcesManager::NULL_GDRESOURCEMANAGER = GDResourcesManager::NULL_GDRESOURCEMANAGER_owner();

GDResourcesManager::GDResourcesManager(JSONObject* jsonObject) : logUtil(LogUtil::getInstance()), resourceList(new BasicArrayListD()){

                        if((dynamic_cast<const void*>(jsonObject) == dynamic_cast<const void*>(JSONObject::NULL_JSONOBJECT)))
                        
                                    {
                                    
                                    }
                                
                        else {
                            
    CommonStrings* commonStrings = CommonStrings::getInstance();;
    

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    

    GDResourceFactory* resourceFactory = GDResourceFactory::getInstance();;
    

    JSONArray* conditionJSONArray = jsonObject->getJSONArray(gdProjectStrings->RESOURCES);;
    

    int32_t size = conditionJSONArray->length();;
    

    JSONObject* nextJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= conditionJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->resourceList, resourceFactory->create(nextJSONObject)));;
    
}

this->logUtil->putF(this->RESOURCES +this->resourceList->size(), this, commonStrings->CONSTRUCTOR);
    

                        }
                            
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCESMANAGER_CPP
