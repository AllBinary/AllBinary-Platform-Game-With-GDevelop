
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_CPP
        #define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.h"
        
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/gdevelop/json/GDProjectStrings.h>

      
#include <org/allbinary/gdevelop/json/event/GDEvent.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/json/JSONObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.h")
#include "org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.h"
#elif __has_include("GDIncludeConfigFactory.h")
#include "GDIncludeConfigFactory.h"
#endif


GDLinkEvent::GDLinkEvent(std::string type, JSONObject* jsonObject) : GDEvent(type, jsonObject), logUtil(LogUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    GDProjectStrings* gdProjectStrings = GDProjectStrings::getInstance();;
    

    GDIncludeConfigFactory* includeConfigFactory = GDIncludeConfigFactory::getInstance();;
    

    JSONObject* includeJSONObject = jsonObject->getJSONObject(gdProjectStrings->INCLUDE);;
    
this->includeConfig= includeJSONObject->getInt(gdProjectStrings->INCLUDE_CONFIG);
    
this->target= jsonObject->getString(gdProjectStrings->TARGET);
    

                        if(this->includeConfig == includeConfigFactory->INCLUDE_ALL)
                        
                                    {
                                    this->eventsGroupName= StringUtil::getInstance()->NULL_STRING;
    

                                    }
                                
                             else 
                        if(this->includeConfig == includeConfigFactory->INCLUDE_EVENTS_GROUP)
                        
                                    {
                                    this->eventsGroupName= includeJSONObject->getString(gdProjectStrings->EVENTS_GROUP);
    

                                    }
                                
                        else {
                            this->eventsGroupName= StringUtil::getInstance()->NULL_STRING;
    

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
this->logUtil->put(commonStrings->EXCEPTION, this, commonStrings->CONSTRUCTOR, new Exception());
    

                        }
                            
this->includeStart= 0;
    
this->includeEnd= 0;
    
this->linkWasInvalid= false;
    
}




        #endif //ORG_ALLBINARY_GDEVELOP_JSON_EVENT_BUILTIN_GDLINKEVENT_CPP
