
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDEVENT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDEVENT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/event/GDEvent.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
auto GDEvent::NULL_GDEVENT_owner() -> GDEvent* { static std::unique_ptr<GDEvent> value(new GDEvent(StringUtil::getInstance()->NULL_STRING, JSONObject::NULL_JSONOBJECT)); return value.get(); }
GDEvent* GDEvent::NULL_GDEVENT = GDEvent::NULL_GDEVENT_owner();

GDEvent::GDEvent(std::string type, JSONObject* jsonObject){

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    
this->type= type;
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDEVENT_CPP
