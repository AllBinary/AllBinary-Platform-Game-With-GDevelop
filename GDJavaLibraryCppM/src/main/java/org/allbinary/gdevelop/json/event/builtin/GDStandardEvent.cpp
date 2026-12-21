
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDSTANDARDEVENT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDSTANDARDEVENT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
        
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

        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/gdevelop/json/event/GDEvent.h>

      
#include <org/allbinary/gdevelop/json/event/GDInstruction.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/json/JSONArray.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDEventFactory.h"
#elif __has_include("GDEventFactory.h")
#include "GDEventFactory.h"
#endif


GDStandardEvent::GDStandardEvent(std::string type, JSONObject* jsonObject) : GDEvent(type, jsonObject), conditionList(new BasicArrayListD()), actionList(new BasicArrayListD()), eventList(new BasicArrayListD()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    

    GDEventFactory* eventFactory = GDEventFactory::getInstance();;
    

    JSONArray* conditionJSONArray = jsonObject->getJSONArray(gdProjectStrings->CONDITIIONS);;
    

    int32_t size = conditionJSONArray->length();;
    

    JSONObject* nextJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= conditionJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->conditionList, new GDInstruction(nextJSONObject)));;
    
}


    JSONArray* actionJSONArray = jsonObject->getJSONArray(gdProjectStrings->ACTIONS);;
    
size= actionJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= actionJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->actionList, new GDInstruction(nextJSONObject)));;
    
}


                        if(jsonObject->has(gdProjectStrings->EVENTS))
                        
                                    {
                                    
    JSONArray* eventJSONArray = jsonObject->getJSONArray(gdProjectStrings->EVENTS);;
    
size= eventJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= eventJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->eventList, eventFactory->create(nextJSONObject)));;
    
}


                                    }
                                
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDSTANDARDEVENT_CPP
