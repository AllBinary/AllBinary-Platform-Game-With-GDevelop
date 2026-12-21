
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCEFOLDER_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCEFOLDER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/GDResourceFolder.h"
        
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


GDResourceFolder::GDResourceFolder(JSONObject* jsonObject) : logUtil(LogUtil::getInstance()), resourceList(new BasicArrayListD()){

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->name= jsonObject->getString(gdProjectStrings->NAME);
    

    JSONArray* jsonArray = jsonObject->getJSONArray(gdProjectStrings->RESOURCES);;
    

    int32_t size = jsonArray->length();;
    

    JSONObject* nextJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= jsonArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->resourceList, nextJSONObject->getString(gdProjectStrings->NAME)));;
    
}


    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
this->logUtil->putF(GDResourceFolder::RESOURCES +this->resourceList->size(), this, commonStrings->CONSTRUCTOR);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_GDRESOURCEFOLDER_CPP
