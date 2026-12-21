
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHCHILDVARIABLEEVENT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHCHILDVARIABLEEVENT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/gdevelop/json/event/GDEvent.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/json/JSONArray.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.h"
#elif __has_include("GDStandardEvent.h")
#include "GDStandardEvent.h"
#endif


GDForEachChildVariableEvent::GDForEachChildVariableEvent(std::string type, JSONObject* jsonObject) : GDStandardEvent(type, jsonObject){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->valueIteratorVariableName= jsonObject->getString(gdProjectStrings->VALUE_ITERATOR_VARIABLE_NAME);
    
this->keyIteratorVariableName= jsonObject->getString(gdProjectStrings->KEY_ITERATOR_VARIABLE_NAME);
    
this->iterableVariableName= jsonObject->getString(gdProjectStrings->ITERABLE_VARIABLE_NAME);
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDFOREACHCHILDVARIABLEEVENT_CPP
