
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.h"
        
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

      
#include <org/allbinary/gdevelop/json/event/GDExpression.h>

      
#include <org/allbinary/gdevelop/json/event/GDInstruction.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/json/JSONObject.h>

      
#include <org/json/JSONArray.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#elif __has_include("GDStandardEvent.h")
#include "GDStandardEvent.h"
#endif


GDWhileEvent::GDWhileEvent(std::string type, JSONObject* jsonObject) : GDStandardEvent(type, jsonObject), whileConditionInstructionList(new BasicArrayListD()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->justCreatedByTheUser= false;
    
this->infiniteLoopWarning= jsonObject->getBoolean(gdProjectStrings->INFINITE_LOOP_WARNING);
    

    JSONArray* whileConditionJSONArray = jsonObject->getJSONArray(gdProjectStrings->WHILE_CONDITIONS);;
    

    int32_t size = whileConditionJSONArray->length();;
    

    JSONObject* nextJSONObject;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
nextJSONObject= whileConditionJSONArray->getJSONObject(index);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->whileConditionInstructionList, new GDInstruction(nextJSONObject)));;
    
}

}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDWHILEEVENT_CPP
