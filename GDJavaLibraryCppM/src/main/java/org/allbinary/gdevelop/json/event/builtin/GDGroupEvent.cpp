
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.h"
        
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

      
#include <org/allbinary/gdevelop/json/event/GDExpression.h>

      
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


GDGroupEvent::GDGroupEvent(std::string type, JSONObject* jsonObject) : GDEvent(type, jsonObject), parametersExpressionList(new BasicArrayListD()), eventList(new BasicArrayListD()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    

    GDEventFactory* eventFactory = GDEventFactory::getInstance();;
    
this->name= jsonObject->getString(gdProjectStrings->NAME);
    
this->source= jsonObject->getString(gdProjectStrings->SOURCE);
    
this->creationTime= jsonObject->getInt(gdProjectStrings->CREATION_TIME);
    
this->colorR= jsonObject->getInt(gdProjectStrings->COLOR_R);
    
this->colorG= jsonObject->getInt(gdProjectStrings->COLOR_G);
    
this->colorB= jsonObject->getInt(gdProjectStrings->COLOR_B);
    

    JSONArray* expressionJSONArray = jsonObject->getJSONArray(gdProjectStrings->PARAMETERS);;
    

    int32_t size = expressionJSONArray->length();;
    

    JSONObject* nextJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->parametersExpressionList, new GDExpression(expressionJSONArray->getString(index))));;
    
}


    JSONArray* eventJSONArray = jsonObject->getJSONArray(gdProjectStrings->EVENTS);;
    
size= eventJSONArray->length();
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= eventJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->eventList, eventFactory->create(nextJSONObject)));;
    
}

}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDGROUPEVENT_CPP
